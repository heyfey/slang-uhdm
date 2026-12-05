module child #(parameter logic [7:0] P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (input logic [12:0] a, output logic [7:0] o);
  localparam int N = 8192;
  child #(.P($clog2(8192))) u (.o(o));
endmodule
