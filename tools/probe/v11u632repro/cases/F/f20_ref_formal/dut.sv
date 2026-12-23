module top #(parameter int NB = 4) (input logic clk, input logic [NB-1:0] din, output logic [NB-1:0] dout);
  if (NB > 1) begin : gb
    logic [NB-1:0] st;
    task automatic tk(ref logic [NB-1:0] vv);
      vv = din;
    endtask
    always @(posedge clk) begin tk(st); end
    assign dout = st;
  end
endmodule
