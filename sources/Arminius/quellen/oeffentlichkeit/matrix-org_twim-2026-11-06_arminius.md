## 🔗Dept of Servers 🏢

### 🔗Arminius (website)

Arminius is a new enterprise homeserver in development.

Nico says

Heya, Nico here, with my corporate hat on!

For the last almost 2 years my team at Famedly have been secretly working with
the BWI on a new homeserver for them. Now we finally published the repository
for it and will continue working in the open from now on.

However, the homeserver is not done yet. So please do not actually use it
yet. We want to first make sure it behaves as a proper citizen of the federation
and we still have a few complement tests to pass as well as do a proper audit
and fixup some of the corners we have cut at the start of development.

You might be wondering why one would want to write a new homeserver. We gave one
explanation at The Matrix Conference and thanks to the amazing video and
conference team as well as all the volunteers, you can actually watch the
recording here:
https://conference.matrix.org/watch/#why-is-there-rust-in-our-matrix

If you are not much of a video fan, the brief gist of it is:

- We want a scalable homeserver, that we can run in a high-availability setup
without any single process of failure. (That's what SPOF stands for, right?)

- We want the server to be reliable, because surprises are for people, not
computers!

- And we want it to have all the enterprise-y fun bits like easy to deploy on k8s
and integrate with all the enterprise tools the BWI likes or rather gets to
deal with.

Long term this will also be our base for our MLS work.

So far it has been pretty fun developing a homeserver while trying to follow the
spec and please do expect a few spec clarification PRs as well as contributions
from complement from us. You don't often get to see the spec from that lens and
I hope we can leave the spec in a better place for the next 20 homeservers!

If anything here sounded interesting, do check out our
repo, but
don't look too closely, it is always a bit embarrassing to present something you
have built!

As an aside, we also built our own test suite and have been trying it
out
on Continuwuity, which has been quite interesting. It is a lot of fun to work
with others in the ecosystem!

We also plan to make an MSC out of our
homeserver migration format
once we gathered some experience with it, which will surely make development of
other homeservers more interesting to people, who already have a homeserver
deployed.

That is all I have for you this time. You likely will have to wait for the next
update for a while, but we do intend to share when Arminius becomes usable and
you can try it out. In the meantime you can always find us on Matrix!

