module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] gv;
    assign gv = a;
    wire [7:0] w = gv ^ 8'h1;
    assign o = w;
  end
endmodule
