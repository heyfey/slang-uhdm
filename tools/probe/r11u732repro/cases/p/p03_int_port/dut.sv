module ch (input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module dut (output logic [7:0] o);
  localparam logic [7:0] Info = 8'd5;
  ch c1 (.i(Info), .o(o));
endmodule
