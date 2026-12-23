module top (output logic [7:0] o);
  localparam type T = struct packed { logic [3:0] op; logic [7:0] a; };
  T [3:0] x;
  T s;
  always_comb begin x = '0; s = '0; end
  assign o = x[0].a ^ s.a;
endmodule
