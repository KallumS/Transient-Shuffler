/* The device's colours are Live's (kit/palette.js), and a [v8ui] has none of the
 * images REAPER fades between, so the plug-in is told its host does both: it
 * draws in the house scheme, which the palette turns into Live's, without
 * fades, and leaves Theme and Fades out of its Options menu. After
 * kit/jsfx_device.js, which makes fx, and before the window is first drawn. */
fx.setVar('kt_host', 1);
