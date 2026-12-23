module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic [1:0] dout);
  for (genvar gk = 0; gk < 2; gk++) begin : gb
    function automatic logic red(input logic [NB-1:0] vv);
      return ^vv;
    endfunction
    assign dout[gk] = red(din);
  end
endmodule
