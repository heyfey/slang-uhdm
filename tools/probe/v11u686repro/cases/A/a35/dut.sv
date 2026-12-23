module dut #(parameter type nib_t = logic [3:0]) (input logic [4:0] i, output logic [4:0] o);
  localparam type T = struct packed { nib_t a; logic b; };
  T s;
  assign o = s;
endmodule
