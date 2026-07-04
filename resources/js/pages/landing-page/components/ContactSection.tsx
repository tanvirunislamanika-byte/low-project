import React from 'react';
import { useForm } from '@inertiajs/react';
import { Mail, Phone, MapPin, Send, CheckCircle } from 'lucide-react';
import { toast } from '@/components/custom-toast';
import { useTranslation } from 'react-i18next';


interface ContactSectionProps {
  brandColor?: string;
  flash?: {
    success?: string;
    error?: string;
  };
  settings?: {
    contact_email?: string;
    contact_phone?: string;
    contact_address?: string;
  };
  sectionData?: {
    title?: string;
    subtitle?: string;
    form_title?: string;
    info_title?: string;
    info_description?: string;
    faqs?: Array<{
      question: string;
      answer: string;
    }>;
  };
}

export default function ContactSection({ flash, settings, sectionData, brandColor = '#3b82f6' }: ContactSectionProps) {
    const { t } = useTranslation();
  
  const { data, setData, post, processing, errors, reset } = useForm({
    name: '',
    email: '',
    subject: '',
    message: ''
  });

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    post(route('landing-page.contact'), {
      onSuccess: (page) => {
        reset();
        const successMessage = page.props.flash?.success || 'Thank you for your message. We will get back to you soon!';
        toast.success(successMessage);
      },
      onError: (errors) => {
        const errorMessage = Object.values(errors).join(', ');
        toast.error(errorMessage || 'Failed to send message. Please try again.');
      }
    });
  };

  const contactInfo = [
    {
      icon: Mail,
      title: t('Email Us'),
      content: settings?.contact_email || 'support@advocate.com',
    //   description: 'Send us an email anytime!'
    },
    {
      icon: Phone,
      title: t('Call Us'),
      content: settings?.contact_phone || '+1 (555) 123-4567',
    //   description: 'Mon-Fri from 8am to 5pm'
    },
    {
      icon: MapPin,
      title: t('Visit Us'),
      content: settings?.contact_address || '123 Business Ave, Suite 100',
    //   description: 'San Francisco, CA 94105'
    }
  ].filter(info => info.content); // Only show items that have content

  return (
    <section id="contact" className="relative overflow-hidden pt-24 pb-16 sm:pt-28 sm:pb-20 lg:pt-32 lg:pb-24 bg-white">
      <div className="absolute inset-x-0 top-12 h-40 bg-gray-50" aria-hidden="true" />
      <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="max-w-3xl mb-10 sm:mb-14">
          <span
            className="inline-flex items-center gap-2 rounded-md px-3 py-1 text-sm font-semibold"
            style={{ backgroundColor: `${brandColor}14`, color: brandColor }}
          >
            {t('Contact')}
          </span>
          <h2 className="mt-5 text-3xl md:text-4xl lg:text-5xl font-bold text-gray-950 leading-tight">
            {sectionData?.title || t('Get in Touch')}
          </h2>
          <p className="mt-4 text-lg text-gray-600 leading-relaxed font-medium">
            {sectionData?.subtitle || t('Have questions about advocate? We\'d love to hear from you. Send us a message and we\'ll respond as soon as possible.')}
          </p>
        </div>

        <div className="grid lg:grid-cols-[0.9fr_1.1fr] gap-6 lg:gap-8 items-start">
          <div className="bg-gray-950 text-white rounded-lg p-6 sm:p-8 lg:p-10">
            <h3 className="text-2xl font-bold mb-3">
              {sectionData?.info_title || t('Contact Information')}
            </h3>
            <p className="text-gray-300 leading-relaxed mb-8">
              {sectionData?.info_description || t('We\'re here to help and answer any question you might have. We look forward to hearing from you.')}
            </p>

            <div className="space-y-4">
              {contactInfo.map((info, index) => {
                const IconComponent = info.icon;
                return (
                  <div key={index} className="flex items-start gap-4 rounded-lg border border-white/10 bg-white/5 p-4">
                    <div className="w-11 h-11 rounded-md flex items-center justify-center flex-shrink-0 bg-white text-gray-950">
                      <IconComponent className="w-5 h-5" />
                    </div>
                    <div className="min-w-0">
                      <h4 className="text-sm font-semibold text-gray-300 mb-1">
                        {info.title}
                      </h4>
                      <p className="text-white font-semibold leading-relaxed break-words">
                        {info.content}
                      </p>
                    </div>
                  </div>
                );
              })}
            </div>

            {sectionData?.faqs && sectionData.faqs.length > 0 && (
              <div className="mt-8 rounded-lg border border-white/10 bg-white/5 p-5">
                <h4 className="text-lg font-semibold mb-4">
                  {t('Frequently Asked Questions')}
                </h4>
                <div className="space-y-4">
                  {sectionData.faqs.map((faq, index) => (
                    <div key={index}>
                      <h5 className="font-semibold mb-1">{faq.question}</h5>
                      <p className="text-gray-300 text-sm leading-relaxed">{faq.answer}</p>
                    </div>
                  ))}
                </div>
              </div>
            )}
          </div>

          <div className="bg-white border border-gray-200 rounded-lg p-6 sm:p-8 lg:p-10 shadow-xl shadow-gray-200/70">
            <div className="flex items-center justify-between gap-4 mb-8">
              <div>
                <h3 className="text-2xl font-bold text-gray-950">
                  {sectionData?.form_title || t('Send us a Message')}
                </h3>
                <p className="mt-2 text-sm text-gray-500">
                  {t('Fill out the form and our team will reply shortly.')}
                </p>
              </div>
              <div
                className="hidden sm:flex w-12 h-12 rounded-md items-center justify-center text-white flex-shrink-0"
                style={{ backgroundColor: brandColor }}
              >
                <Send className="w-5 h-5" />
              </div>
            </div>

            {flash?.success && (
              <div className="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-lg mb-6">
                <div className="flex items-center gap-2">
                  <CheckCircle className="w-5 h-5" />
                  <span>{flash.success}</span>
                </div>
              </div>
            )}

            <form onSubmit={handleSubmit} className="space-y-5" role="form" aria-label="Contact form">
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-5">
                <div>
                  <label htmlFor="name" className="block text-sm font-semibold text-gray-800 mb-2">
                    {t('Full Name')} <span className="text-red-500" aria-label="required">*</span>
                  </label>
                  <input
                    type="text"
                    id="name"
                    value={data.name}
                    onChange={(e) => setData('name', e.target.value)}
                    className="w-full px-4 py-3 border border-gray-300 rounded-md bg-gray-50 focus:bg-white focus:ring-2 disabled:bg-gray-100 disabled:cursor-not-allowed"
                    style={{ '--tw-ring-color': brandColor } as React.CSSProperties}
                    placeholder={t('Your full name')}
                    required
                    disabled={processing}
                  />
                  {errors.name && <p className="text-red-600 text-sm mt-1">{errors.name}</p>}
                </div>

                <div>
                  <label htmlFor="email" className="block text-sm font-semibold text-gray-800 mb-2">
                    {t('Email Address')} <span className="text-red-500" aria-label="required">*</span>
                  </label>
                  <input
                    type="email"
                    id="email"
                    value={data.email}
                    onChange={(e) => setData('email', e.target.value)}
                    className="w-full px-4 py-3 border border-gray-300 rounded-md bg-gray-50 focus:bg-white focus:ring-2 disabled:bg-gray-100 disabled:cursor-not-allowed"
                    style={{ '--tw-ring-color': brandColor } as React.CSSProperties}
                    placeholder="your@email.com"
                    required
                    disabled={processing}
                  />
                  {errors.email && <p className="text-red-600 text-sm mt-1">{errors.email}</p>}
                </div>
              </div>

              <div>
                <label htmlFor="subject" className="block text-sm font-semibold text-gray-800 mb-2">
                  {t('Subject')} <span className="text-red-500" aria-label="required">*</span>
                </label>
                <input
                  type="text"
                  id="subject"
                  value={data.subject}
                  onChange={(e) => setData('subject', e.target.value)}
                  className="w-full px-4 py-3 border border-gray-300 rounded-md bg-gray-50 focus:bg-white focus:ring-2 disabled:bg-gray-100 disabled:cursor-not-allowed"
                  style={{ '--tw-ring-color': brandColor } as React.CSSProperties}
                  placeholder={t('What\'s this about?')}
                  required
                  disabled={processing}
                />
                {errors.subject && <p className="text-red-600 text-sm mt-1">{errors.subject}</p>}
              </div>

              <div>
                <label htmlFor="message" className="block text-sm font-semibold text-gray-800 mb-2">
                  {t('Message')} <span className="text-red-500" aria-label="required">*</span>
                </label>
                <textarea
                  id="message"
                  rows={6}
                  value={data.message}
                  onChange={(e) => setData('message', e.target.value)}
                  className="w-full px-4 py-3 border border-gray-300 rounded-md bg-gray-50 focus:bg-white focus:ring-2 resize-none disabled:bg-gray-100 disabled:cursor-not-allowed"
                  style={{ '--tw-ring-color': brandColor } as React.CSSProperties}
                  placeholder={t('Tell us more about your inquiry...')}
                  required
                  disabled={processing}
                />
                {errors.message && <p className="text-red-600 text-sm mt-1">{errors.message}</p>}
              </div>

              <button
                type="submit"
                disabled={processing}
                className="w-full text-white px-8 py-4 rounded-md transition-colors font-semibold disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2 shadow-lg shadow-gray-300/60"
                style={{ backgroundColor: brandColor }}
                aria-label={processing ? 'Sending message' : 'Send contact message'}
              >
                {processing ? (
                  <>
                    <div className="w-5 h-5 border-2 border-white border-t-transparent rounded-full animate-spin"></div>
                    {t('Sending...')}
                  </>
                ) : (
                  <>
                    <Send className="w-5 h-5" />
                    {t('Send Message')}
                  </>
                )}
              </button>
            </form>
          </div>
        </div>
      </div>
    </section>
  );
}