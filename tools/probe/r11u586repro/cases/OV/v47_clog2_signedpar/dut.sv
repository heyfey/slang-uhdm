module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (input logic [12:0] a, output logic [7:0] o);
  localparam int N = 8192;
  localparam logic signed [15:0] SN = 16'sd8192;
  child #(.P($clog2(SN))) u (.o(o));
endmodule
