package fn_pkg;
  function automatic logic [7:0] inc(logic [7:0] x);
    return x + 8'd1;
  endfunction
  function automatic logic [7:0] dbl(logic [7:0] x);
    return x << 1;
  endfunction
  task automatic nop(input logic a, output logic b);
    b = a;
  endtask
  parameter int K = 3;
endpackage
module user (input logic [7:0] a, output logic [7:0] y, output logic [7:0] z);
  function automatic logic [7:0] own_first(logic [7:0] x);
    return ~x;
  endfunction
  import fn_pkg::dbl;
  function automatic logic [7:0] own_mid(logic [7:0] x);
    return x ^ 8'h0f;
  endfunction
  import fn_pkg::inc;
  import fn_pkg::nop;
  function automatic logic [7:0] own_last(logic [7:0] x);
    return dbl(inc(x));
  endfunction
  assign y = own_last(own_first(a));
  assign z = own_mid(a);
endmodule
module hdr import fn_pkg::inc, fn_pkg::dbl; (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] loc(logic [7:0] x);
    return inc(dbl(x));
  endfunction
  assign y = loc(a);
endmodule
module off (input logic [7:0] a, output logic [7:0] y);
  import fn_pkg::inc;
  function automatic logic [7:0] loc_a(logic [7:0] x);
    return inc(x);
  endfunction
  import fn_pkg::dbl;
  function automatic logic [7:0] loc_b(logic [7:0] x);
    return dbl(loc_a(x));
  endfunction
  assign y = loc_b(a);
endmodule
module top (input logic [7:0] a, output logic [7:0] y, output logic [7:0] z, output logic [7:0] q);
  user u_user (.a, .y, .z);
  if (0) begin : g_off
    off u_off (.a, .y(q));
  end else begin : g_on
    hdr u_hdr (.a, .y(q));
  end
endmodule
