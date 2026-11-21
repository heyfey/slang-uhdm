// v11u502 VA: a paren-less function with every unpacked kind: fixed, queue, dynamic, assoc by string, int and wildcard, 2-D mixed.
module top;
  function int f;
    int fx [4];
    int q [$];
    int d [];
    int as [string];
    int ai [int];
    byte m [2][3];
    begin
      fx[0] = 1; q.push_back(2); d = new[3]; as["k"] = 4; ai[5] = 6; m[1][2] = 7;
      f = fx[0] + q[0] + d.size() + as["k"] + ai[5] + m[1][2];
    end
  endfunction
  int r;
  initial r = f();
endmodule
