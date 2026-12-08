package pk; localparam logic [7:0] Q = 8'h5; parameter logic [7:0] P = Q; parameter logic [7:0] R = 8'(4'h3); endpackage
module child import pk::*; (input logic [7:0] a, output logic o);
  always_comb begin case (a) R: o = 1; default: o = 0; endcase end
endmodule
module mid(input logic [7:0] a, output logic o); child u(.a(a), .o(o)); endmodule
module dut import pk::*; (input logic clk, input logic [7:0] a, output logic o, output logic o2, output logic o3);
  mid m1(.a(a), .o(o)); mid m2(.a(a), .o(o2));
  always_comb begin case (a) R: o3 = 1; default: o3 = 0; endcase end
endmodule
