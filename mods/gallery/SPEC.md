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
- The module is available only for the exact pinned XP3800 firmware on SDK 27.
  Both the Wave compatibility check and the standalone installer enforce the
  firmware match.
