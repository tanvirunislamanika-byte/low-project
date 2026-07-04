import React from 'react';
import { Head, usePage } from '@inertiajs/react';
import { CreditCard, Users, Smartphone, QrCode } from 'lucide-react';
import { ReactNode, useEffect, useState } from 'react';
import { useTranslation } from 'react-i18next';
import { LanguageSwitcher } from '@/components/language-switcher';
import AuthLanguageDropdown from '@/components/auth/auth-language-dropdown';
import { useBrand } from '@/contexts/BrandContext';
import { useAppearance, THEME_COLORS } from '@/hooks/use-appearance';
import { useFavicon } from '@/hooks/use-favicon';
import CookieConsentBanner from '@/components/CookieConsentBanner';

interface AuthLayoutProps {
    children: ReactNode;
    title: string;
    description?: string;
    icon?: ReactNode;
    status?: string;
    statusType?: 'success' | 'error';
    showSideVisual?: boolean;
}

function hexToAdjustedRgba(hex, opacity = 1, adjust = 0) {
    hex = hex.replace("#", "");
    let r = parseInt(hex.slice(0, 2), 16);
    let g = parseInt(hex.slice(2, 4), 16);
    let b = parseInt(hex.slice(4, 6), 16);
    const clamp = (v) => Math.max(-1, Math.min(1, v));
    const getF = (ch) =>
        typeof adjust === "number" ? clamp(adjust) : clamp(adjust[ch] ?? 0);
    const adj = (c, f) =>
        f < 0 ? Math.floor(c * (1 + f)) : Math.floor(c + (255 - c) * f);
    const rr = adj(r, getF("r"));
    const gg = adj(g, getF("g"));
    const bb = adj(b, getF("b"));
    return opacity === 1
        ? `#${rr.toString(16).padStart(2, "0")}${gg
            .toString(16)
            .padStart(2, "0")}${bb.toString(16).padStart(2, "0")}`.toUpperCase()
        : `rgba(${rr}, ${gg}, ${bb}, ${opacity})`;
}


export default function AuthLayout({
    children,
    title,
    description,
    icon,
    status,
    statusType = 'success',
    showSideVisual = false,
}: AuthLayoutProps) {
    useFavicon();
    const { t } = useTranslation();
    const [mounted, setMounted] = useState(false);
    const { logoLight, logoDark, themeColor, customColor } = useBrand();
    const { appearance } = useAppearance();
    const globalSettings = (usePage().props as any).globalSettings;
    const userLanguage = (usePage().props as any).userLanguage;

    const resolvePublicAsset = (path?: string, fallback = '') => {
        const candidate = path || fallback;
        if (!candidate) return '';
        if (candidate.startsWith('http')) return candidate;

        const cleanPath = candidate.replace(/^public[\\/]/, '').replace(/\\/g, '/');
        return cleanPath.startsWith('/') ? cleanPath : `/${cleanPath}`;
    };

    const currentLogo = resolvePublicAsset(
        (appearance === 'dark' ? globalSettings?.logoLight : globalSettings?.logoDark) ||
        globalSettings?.logoDark ||
        globalSettings?.logoLight ||
        (appearance === 'dark' ? logoLight : logoDark) ||
        logoDark ||
        logoLight,
        'images/logo.png'
    );
    const sideLogo = resolvePublicAsset(
        globalSettings?.logoDark || globalSettings?.logoLight || logoDark || logoLight,
        'images/logo.png'
    );
    const primaryColor = themeColor === 'custom' ? customColor : THEME_COLORS[themeColor as keyof typeof THEME_COLORS];

    useEffect(() => {
        setMounted(true);
    }, []);

    // RTL Support for auth pages - Apply immediately and persist
    const applyRTLDirection = React.useCallback(() => {
        const isDemo = globalSettings?.is_demo || false;
        const currentLang = userLanguage || globalSettings?.defaultLanguage || 'en';
        const isRTLLanguage = ['ar', 'he'].includes(currentLang);
        let dir = 'ltr';

        const getCookie = (name: string): string | null => {
            if (typeof document === 'undefined') return null;
            const value = `; ${document.cookie}`;
            const parts = value.split(`; ${name}=`);
            if (parts.length === 2) {
                const cookieValue = parts.pop()?.split(';').shift();
                return cookieValue ? decodeURIComponent(cookieValue) : null;
            }
            return null;
        };

        // Check RTL setting from cookies/globalSettings
        const layoutDirection = isDemo ? getCookie('layoutDirection') : globalSettings?.layoutDirection;
        const isRTLSetting = layoutDirection === 'right';

        // Apply RTL if: 1) Language is ar/he OR 2) RTL setting is enabled
        if (isRTLLanguage || isRTLSetting) {
            dir = 'rtl';
        }

        // Apply direction immediately
        document.documentElement.dir = dir;
        document.documentElement.setAttribute('dir', dir);
        document.body.dir = dir;
        
        return dir;
    }, [userLanguage, globalSettings?.defaultLanguage, globalSettings?.is_demo, globalSettings?.layoutDirection]);

    // Apply RTL on mount and when dependencies change
    React.useLayoutEffect(() => {
        const direction = applyRTLDirection();
        
        // Listen for language changes from the language switcher
        const handleLanguageChange = (event: CustomEvent) => {
            const { language, direction: newDirection } = event.detail;
            // Convert 'right'/'left' to 'rtl'/'ltr'
            const dir = newDirection === 'right' ? 'rtl' : 'ltr';
            
            document.documentElement.dir = dir;
            document.documentElement.setAttribute('dir', dir);
            document.body.dir = dir;
        };

        // Listen for both standard and landing page language change events
        window.addEventListener('languageChanged', handleLanguageChange as EventListener);
        window.addEventListener('languageDirectionChanged', handleLanguageChange as EventListener);
        
        // Ensure direction persists after any DOM changes
        const observer = new MutationObserver(() => {
            const currentDir = document.documentElement.dir;
            if (currentDir !== direction && !['rtl', 'ltr'].includes(currentDir)) {
                document.documentElement.dir = direction;
                document.documentElement.setAttribute('dir', direction);
            }
        });
        
        observer.observe(document.documentElement, {
            attributes: true,
            attributeFilter: ['dir']
        });
        
        // Cleanup function
        return () => {
            observer.disconnect();
            window.removeEventListener('languageChanged', handleLanguageChange as EventListener);
            window.removeEventListener('languageDirectionChanged', handleLanguageChange as EventListener);
            // Reset to LTR when leaving auth layout
            document.documentElement.dir = 'ltr';
            document.documentElement.setAttribute('dir', 'ltr');
            document.body.dir = 'ltr';
        };
    }, [applyRTLDirection]);


     return (
        <div className="min-h-screen bg-white relative overflow-hidden">
            <Head title={title} />


            {/* Language Dropdown */}
            <div className="absolute top-6 right-6 z-10 md:block hidden">
                <LanguageSwitcher />
            </div>

            <div className="flex items-center justify-center min-h-screen p-6">
                <div className={`w-full ${showSideVisual ? 'max-w-5xl lg:grid lg:grid-cols-2 lg:items-stretch lg:gap-0' : 'max-w-md'}`}>
                    {/* Logo */}
                    <div className={`${showSideVisual ? 'lg:hidden' : ''} text-center mb-8`}>
                        <div className="relative lg:inline-block pb-2 lg:px-6">
                            {currentLogo ? (
                                <img src={currentLogo} alt="Logo" className="w-auto mx-auto"  />
                            ) : (
                                <CreditCard className="h-8 w-8 mx-auto" style={{ color: primaryColor }} />
                            )}
                        </div>
                    </div>

                    {/* Main Card */}
                    <div className={showSideVisual ? 'relative h-full' : 'relative'}>
                        {/* Corner accents */}
                        {!showSideVisual && (
                            <>
                                <div className="absolute -top-3 -left-3 w-6 h-6 border-l-2 border-t-2 rounded-tl-md" style={{ borderColor: primaryColor }}></div>
                                <div className="absolute -bottom-3 -right-3 w-6 h-6 border-r-2 border-b-2 rounded-br-md" style={{ borderColor: primaryColor }}></div>
                            </>
                        )}

                        <div className={`h-full bg-white border border-gray-200 rounded-lg lg:p-8 p-4 lg:pt-5 shadow-sm ${showSideVisual ? 'lg:rounded-r-none lg:border-r-0' : ''}`}>
                            {/* Header */}
                            <div className="text-center mb-4">
                                {icon && (
                                    <div
                                        className="mx-auto mb-4 flex h-14 w-14 items-center justify-center rounded-full"
                                        style={{ backgroundColor: `${primaryColor}20` }}
                                    >
                                        {icon}
                                    </div>
                                )}
                                <h1 className="text-2xl font-semibold text-gray-900 mb-1.5 tracking-wide">{title}</h1>
                                <div className="w-12 h-px mx-auto mb-2.5" style={{ backgroundColor: primaryColor }}></div>
                                {description && (
                                    <p className="text-gray-700 text-sm">{description}</p>
                                )}
                            </div>

                            {status && (
                                <div className={`mb-6 text-center text-sm font-medium ${statusType === 'success'
                                        ? 'text-green-700 dark:text-green-400 bg-green-50 dark:bg-green-900/20 border-green-200 dark:border-green-800/30'
                                        : 'text-red-700 dark:text-red-400 bg-red-50 dark:bg-red-900/20 border-red-200 dark:border-red-800/30'
                                    } p-3 rounded-lg border`}>
                                    {status}
                                </div>
                            )}

                            {children}
                        </div>
                    </div>

                    {showSideVisual && (
                        <div className="hidden md:flex min-h-[620px] items-stretch justify-center lg:col-start-2">
                            <div className="relative flex w-full flex-col items-center justify-center overflow-hidden rounded-lg rounded-l-none border border-l-0 border-gray-200 bg-white/80 px-10 py-12 shadow-sm backdrop-blur-sm">
                                <div className="absolute inset-0 opacity-60" style={{
                                    backgroundImage: `radial-gradient(circle at 28% 20%, ${primaryColor}22 0, transparent 30%), radial-gradient(circle at 82% 76%, ${primaryColor}1A 0, transparent 32%)`
                                }}></div>
                                <div className="relative z-[1] mb-10 flex flex-col items-center text-center">
                                    <div className="flex h-24 items-center justify-center px-6 py-4">
                                        <img
                                            src="/images/logo.png"
                                            alt="Yess Law logo"
                                            className="max-h-16 w-auto object-contain"
                                            
                                        />
                                    </div>
                                    <h2 className="mt-5 text-3xl font-semibold text-gray-900">Yess Law</h2>
                                    <p className="mt-2 text-sm text-gray-600">Manage your legal operations efficiently.</p>
                                </div>
                                <div className="relative z-[1] flex w-full items-center justify-center">
                                    <img
                                        src="/images/rightimage.png"
                                        alt="Login visual"
                                        className="auth-floating-image max-h-[300px] w-full max-w-[380px] object-contain drop-shadow-2xl"
                                    />
                                </div>
                            </div>
                        </div>
                    )}
                    {/* Footer */}
                    <div className="text-center mt-6 lg:col-span-2">
                            <div className="inline-flex items-center space-x-2 bg-white backdrop-blur-sm rounded-md px-4 py-2 border border-gray-200">
                                <p className="text-sm text-gray-500">{globalSettings?.footerText || '© 2026 Advocate SaaS'}</p>
                            </div>
                    </div>
                </div>

            </div>
            <style>{`
                @keyframes authFloat {
                    0%, 100% { transform: translateY(0); }
                    50% { transform: translateY(-18px); }
                }

                .auth-floating-image {
                    animation: authFloat 4.5s ease-in-out infinite;
                }
            `}</style>
            <CookieConsentBanner />
        </div>
    );
}