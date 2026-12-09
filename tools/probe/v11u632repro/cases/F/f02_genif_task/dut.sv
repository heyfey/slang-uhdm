module top #(parameter int NB = 4) (input logic clk, input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    task automatic tk(input logic [NB-1:0] vv, output logic oo);
      oo = ^vv;
    endtask
    always_ff @(posedge clk) tk(din, dout);
  end
endmodule
