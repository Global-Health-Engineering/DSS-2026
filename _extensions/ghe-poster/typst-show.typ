#show: doc => poster(
$if(title)$
  title: [$title$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
    (name: [$it.name.literal$], affiliation: $if(it.affiliations)$[$for(it.affiliations)$$it.name$$sep$, $endfor$]$else$none$endif$),
$endfor$
  ),
$endif$
$if(event)$
  event: [$event$],
$endif$
$if(takeaway)$
  takeaway: [$takeaway$],
$endif$
$if(logos)$
  logos: (
$for(logos)$
    (path: "$it.path$", width: $if(it.width)$$it.width$$else$auto$endif$, height: $if(it.height)$$it.height$$else$auto$endif$),
$endfor$
  ),
$endif$
$if(contact)$
  contact: [$contact$],
$endif$
$if(footer-note)$
  footer-note: [$footer-note$],
$endif$
  doc,
)
