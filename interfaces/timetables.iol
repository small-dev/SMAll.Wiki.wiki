type TimeTableRequest: void {
  .agency: string
  .line: string
  .stop: string
}

type TripType: void {
  .trip : void {
    .agency: string
    .id: string
  }
  .time: string
}

type TimeTableResponse: void {
  ._* : TripType
}

interface TimeTableInterface {
  RequestResponse: timetable( TimeTableRequest )( TimeTableResponse )
}