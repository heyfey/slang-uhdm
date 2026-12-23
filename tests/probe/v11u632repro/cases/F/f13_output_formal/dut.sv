module top #(parameter int NB = 4) (input logic clk, input logic [NB-1:0] din, output logic [NB-1:0] dout);
  if (NB > 1) begin : gb
    function automatic void cp(input logic [NB-1:0] vv, output logic [NB-1:0] oo);
      oo = vv;
    endfunction
    always_comb cp(din, dout);
  end
endmodule
