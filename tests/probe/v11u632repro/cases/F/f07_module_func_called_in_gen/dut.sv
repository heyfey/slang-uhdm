module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  function automatic logic red(input logic [NB-1:0] vv);
    return ^vv;
  endfunction
  if (NB > 1) begin : gb
    assign dout = red(din);
  end
endmodule
