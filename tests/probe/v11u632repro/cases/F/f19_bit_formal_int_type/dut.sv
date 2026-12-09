module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    function automatic bit red(input bit [NB-1:0] vv, input int unsigned nn);
      return ^vv;
    endfunction
    assign dout = red(din, 3);
  end
endmodule
