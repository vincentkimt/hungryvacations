import { api, LightningElement } from 'lwc';

export default class MeetingRoom extends LightningElement {

@api meetingRoomInfo;//object value comes from parent component "meetingRooms", this is a public property hence use @api
//they are reactive in nature.

@api showRoomInfo=false;


}