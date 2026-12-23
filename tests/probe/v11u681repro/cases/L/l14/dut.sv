module dut #(parameter type entry_t = logic [3:0],
  parameter type bundle_t = struct packed { logic [7:0] hdr; entry_t [3:0] arr; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  assign b = f;
  assign o = b.arr[1][0];
endmodule
module top(input logic [23:0] f, output logic o);
  dut u(.f(f), .o(o));
endmodule
