# Copyright (C) 2026 Heptazhou <zhou@0h7z.com>
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as
# published by the Free Software Foundation, version 3.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

using Exts
using JSON5: json, parse

const dir = "bucket"
const esc(s::Vector{String}) = replace.(s, '\t' => ' '^4)

const fs = filter!(Fix1(isfile, dir), readdir(dir))
const js = filter!(endswith(".json"), copy(fs))
const ps = filter!(endswith(".ps1"), copy(fs))

for p ∈ ps
	q = first(splitext(p))
	v = esc(filter!(contains(r"^\s*[^\s#]"), readlines("$dir/$p")))
	x = 1 ≡ length(v) ? only(v) : (v)
	for f ∈ filter(startswith(q), js)
		d = parse(readstr("$dir/$f"))
		d["post_install"] ≠ x ? d["post_install"] = x : continue
		@info write("$dir/$f", json(d, 4)) => f
	end
end

