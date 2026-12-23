module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic logic red(logic [NB-1:0] vv);
      return ^vv;
    endfunction
  end
  assign dout = gb.red(din);
endmodule
