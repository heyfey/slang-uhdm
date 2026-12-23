module child #(parameter P = 16*2) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (input logic [12:0] a, output logic [7:0] o);
  localparam int N = 8192;
  child #(.P($unsigned(10 + 3))) u (.o(o));
endmodule
