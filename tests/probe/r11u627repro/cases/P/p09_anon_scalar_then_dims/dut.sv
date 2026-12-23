module top (output logic o);
  localparam type T = struct packed { logic [3:0] op; logic [7:0] a; };
  T s;
  T [3:0] x;
  always_comb begin s = '0; x = '0; end
endmodule
