module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic logic red(input logic [NB-1:0] vv);
      logic [NB-1:0] tt;
      tt = vv;
      return ^tt;
    endfunction
    assign dout = red(din);
  end
endmodule
