package src;
  typedef struct packed { logic [7:0] hi; logic [7:0] lo; } pair_t;
  function automatic logic [7:0] fold(logic [31:0] data, int sel);
    logic [31:0] acc;
    logic [15:0] mid;
    pair_t pr;
    acc = data;
    mid = acc[23:8];
    pr = mid;
    acc[7:0] = mid[15:8] ^ data[31:24];
    fold = acc[sel*8 +: 8] ^ pr.lo[3:0] ^ mid[7 -: 4];
    fold[3:0] = acc[3:0];
  endfunction
  task automatic rot(input logic [15:0] d, output logic [15:0] q);
    logic [15:0] t;
    t = d;
    q = {t[7:0], t[15:8]};
    if (t[15:12] == 4'hF) q[3:0] = t[11:8];
  endtask
  function int plain(int a);
    int r;
    r = a;
    plain = r[0] + r[15:0];
  endfunction
endpackage
package mid;
  import src::*;
endpackage
package last;
  import src::fold;
  import src::rot;
endpackage
module dut import src::plain; (input logic [31:0] d, output logic [7:0] o);
  assign o = src::fold(d, 1);
endmodule
