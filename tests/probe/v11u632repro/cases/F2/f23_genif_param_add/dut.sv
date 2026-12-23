module top #(parameter int NB = 2, parameter int NM = 2) (input logic [3:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic logic red(input logic [NB+NM-1:0] vv);
      return ^vv;
    endfunction
    assign dout = red(din);
  end
endmodule
