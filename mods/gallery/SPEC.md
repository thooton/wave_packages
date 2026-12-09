# Gallery Improved behavior

- On its supported XP3800 firmware, stock Gallery opens and draws albums,
  thumbnail grids and photos without the colored-line corruption. Opening an
  album, scrolling both ways and returning from a photo keep the same D-pad
  controls, focus and stock screen layout.
- Gallery's **Select item** screen, invoked by an image `GET_CONTENT` request,
  draws and scrolls the same way. Picking an image returns the stock content URI
  with the same access as on stock; backing out cancels the request.
- The APK keeps its stock identity, signer, manifest and resources. Installing
  and removing the systemless module does not rewrite media or Gallery data.
- The installer requires an XP3800 on SDK 27 with the exact supported stock
  APK at the original path. It refuses differently packaged, updated or
  modified copies rather than overlaying them. Wave's firmware list is an
  advisory for builds not tested on hardware, not an install allowlist.
