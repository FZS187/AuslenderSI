export function localDateKey(date: Date): string {
  const year = String(date.getFullYear()).padStart(4, '0')
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${year}-${month}-${day}`
}

export function shiftMonth(month: Date, delta: number): Date {
  return new Date(month.getFullYear(), month.getMonth() + delta, 1)
}

export function monthDays(month: Date): (Date | null)[] {
  const year = month.getFullYear()
  const index = month.getMonth()
  // Convert JavaScript's Sunday-first weekday to a Monday-first column.
  const offset = (new Date(year, index, 1).getDay() + 6) % 7
  const count = new Date(year, index + 1, 0).getDate()
  const length = Math.ceil((offset + count) / 7) * 7
  return Array.from({ length }, (_, i) => {
    const day = i - offset + 1
    return day < 1 || day > count ? null : new Date(year, index, day)
  })
}

export function groupDeadlines<T extends { dueAt: string }>(items: readonly T[]): Map<string, T[]> {
  const groups = new Map<string, T[]>()
  const dated = items.map(item => ({ item, date: new Date(item.dueAt) }))
  dated.sort((a, b) => a.date.getTime() - b.date.getTime())
  for (const { item, date } of dated) {
    const key = localDateKey(date)
    const group = groups.get(key)
    if (group) group.push(item)
    else groups.set(key, [item])
  }
  return groups
}
