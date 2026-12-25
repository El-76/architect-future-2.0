## Каталог доменных событий

| Событие | Источник | Подписчики и реакция |
|---|---|---|
| `PatientRegistered` | Управление пациентами | Финансовый профиль: создать или обновить связь с финансовым клиентом, если это разрешено правилами и согласием |
| `PatientConsentGranted` | Управление пациентами | Финансовый профиль: обновить разрешённые цели и каналы обработки |
| `VisitBooked` / `VisitCancelled` | Управление расписанием | Медицинское обслуживание: запланировать / отменить приём | 
| `AppointmentCompleted` | Медицинское обслуживание | Учёт медицинских услуг: зафиксировать завершённую услугу |
| `LabTestRequested` | Медицинское обслуживание | Диагностика и исследования: отправить в лабораторию заказ на анализ |
| `LabTestProcessed` | Диагностика и исследования | Медицинское обслуживание: учесть доступный результат; Учёт медицинских услуг: зафиксировать услугу |
| `AIStudyRequested` | Медицинское обслуживание | Диагностика и исследования: запустить ИИ-исследование |
| `AIStudyProcessed` | Диагностика и исследования | Медицинское обслуживание: учесть доступный результат; Учёт медицинских услуг: зафиксировать услугу |
| `MedicalServiceRecorded` | Учёт медицинских услуг | Платежи и расчёты: рассчитать и выставить счёт |
| `InvoiceIssued` |  Платежи и расчёты | Медицинский интерфейс: показать пациенту сумму и состояние счёта; Кредитование: сформировать кредитный договор |
| `PaymentReceived` | Платежи и расчёты | Медицинские начисления: отметить оплату; аналитика: учесть поступление |
| `LoanContractSigned` | Кредитование | Платежи и расчёты: настроить предусмотренный договором график перечислений или погашения |

## Минимальные контракты событий

Все события несут общую часть: `eventId` (уникальный ID публикации), `eventType`, `schemaVersion`, `occurredAt` (UTC), `producer`, `correlationId` и `causeId` (если есть исходное событие/команда). Подписчики обрабатывают `eventId` идемпотентно. Время публикации ниже означает момент фиксации соответствующего факта в источнике; публикация выполняется после фиксации транзакции через outbox. В сообщении передаются только идентификаторы и данные, необходимые подписчикам; медицинские сведения не включаются в финансовые события.

| Событие | Публикуется, когда | Ключевые поля сообщения (помимо общего конверта) |
|---|---|---|
| `PatientRegistered` | Профиль пациента успешно зарегистрирован | `patientId`, `registeredAt` |
| `PatientConsentGranted` | Согласие сохранено как предоставленное и вступило в силу | `consentId`, `patientId`, `purpose`, `scope`, `consentVersion`, `grantedAt`, `expiresAt` (если есть) |
| `VisitBooked` | Запись подтверждена и слот зарезервирован | `bookingId`, `patientId`, `doctorId`, `clinicId`, `startsAt`, `endsAt` |
| `VisitCancelled` | Подтверждённая запись переведена в отменённое состояние | `bookingId`, `patientId`, `cancelledAt`, `reasonCode` (если есть) |
| `AppointmentCompleted` | Приём закрыт как состоявшийся | `visitId`, `patientId`, `doctorId`, `completedAt`, `bookingId` (если есть) |
| `LabTestRequested` | Назначение анализа принято и запрос передан в диагностику | `studyRequestId`, `patientId`, `visitId`, `testCode`, `requestedAt`, `providerId` (если выбран) |
| `LabTestProcessed` | Лабораторный результат принят и сохранён как доступный | `studyRequestId`, `patientId`, `resultId`, `status`, `processedAt`, `providerId` |
| `AIStudyRequested` | Запрос ИИ-исследования принят диагностическим контекстом | `studyRequestId`, `patientId`, `visitId`, `studyType`, `requestedAt`, `inputReference` |
| `AIStudyProcessed` | Результат ИИ-исследования сохранён и доступен потребителям | `studyRequestId`, `patientId`, `resultId`, `status`, `processedAt`, `modelVersion`, `reviewRequired` |
| `MedicalServiceRecorded` | Факт оказания услуги подтверждён и запись услуги сохранена | `serviceRecordId`, `patientId`, `serviceCode`, `providedAt`, `amount`, `currency` |
| `InvoiceIssued` | Счёт сформирован и получил статус выставленного | `invoiceId`, `patientId`, `serviceRecordIds`, `totalAmount`, `currency`, `issuedAt`, `dueAt` |
| `PaymentReceived` | Платёж подтверждён как полученный платёжным контекстом | `paymentId`, `invoiceId` (если применимо), `amount`, `currency`, `receivedAt`, `providerPaymentId` |
| `LoanContractSigned` | Подпись договора подтверждена и договор вступил в силу | `loanContractId`, `loanApplicationId`, `financialCustomerId`, `signedAt`, `principal`, `currency`, `scheduleReference` |

