#include <assert.h>
#include <stdio.h>
#include "sauberry_audio_policy.h"
int main(void) {
  const char *usb="alsa_output.usb-C-Media_Electronics_Inc._USB_Audio_Device-00.analog-stereo";
  const char *built_in="alsa_output.platform-fe00b840.mailbox.stereo-fallback";
  assert(sb9_audio_sink_visible(usb));
  assert(sb9_audio_sink_visible(built_in));
  assert(sb9_audio_sink_visible("sauberry_vban_rx"));
  assert(!sb9_audio_sink_visible("sauberry_data_rx"));
  assert(!sb9_audio_sink_visible("sauberry_data_test"));
  assert(!sb9_audio_sink_visible(NULL));
  assert(!sb9_audio_sink_visible(""));
  assert(sb9_audio_source_visible("alsa_input.usb-C-Media.mono-fallback", 0));
  assert(sb9_audio_source_visible("sauberry_vban_tx", 0));
  assert(!sb9_audio_source_visible("sauberry_data_rx.monitor", 1));
  assert(!sb9_audio_source_visible("sauberry_vban_rx.monitor", 0));
  assert(!sb9_audio_source_visible("alsa_output.usb-C-Media.monitor", 0));
  assert(!sb9_audio_source_visible("monitor-with-unusual-name", 1));
  assert(!sb9_audio_source_visible("sauberry_data_tx", 0));
  assert(!sb9_audio_source_visible(NULL, 0));
  assert(sb9_audio_sink_priority(usb) > sb9_audio_sink_priority(built_in));
  assert(sb9_audio_sink_priority(built_in) > 0);
  assert(sb9_audio_sink_priority("sauberry_vban_rx") == 0);
  assert(sb9_audio_sink_priority("sauberry_data_rx") == 0);
  assert(sb9_audio_rx_route(usb,"1",0) == SB9_ROUTE_NORMAL);
  assert(sb9_audio_rx_route(built_in,"1",0) == SB9_ROUTE_NORMAL);
  assert(sb9_audio_rx_route("sauberry_vban_rx","1",0) == SB9_ROUTE_DATA_ONLY);
  assert(sb9_audio_rx_route("sauberry_vban_rx","1",1) == SB9_ROUTE_REFUSE);
  assert(sb9_audio_rx_route("sauberry_vban_rx","0",0) == SB9_ROUTE_NORMAL);
  assert(sb9_audio_rx_route("sauberry_vban_rx",NULL,0) == SB9_ROUTE_NORMAL);
  assert(sb9_audio_rx_route("sauberry_data_rx","1",0) == SB9_ROUTE_REFUSE);
  puts("Audio policy: 26/26 assertions passed");
  return 0;
}
