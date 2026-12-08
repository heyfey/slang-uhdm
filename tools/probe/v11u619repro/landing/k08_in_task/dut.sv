package pk; localparam logic [7:0] Q = 8'h5; parameter logic [7:0] P = Q; parameter logic [7:0] R = 8'(4'h3); endpackage
module dut import pk::*; (input logic clk, input logic [7:0] a, output logic o, output logic o2);
  task automatic tk(input logic [7:0] v, output logic r); case (v) R: r = 1; default: r = 0; endcase endtask always_comb tk(a, o); assign o2 = 0;
endmodule
