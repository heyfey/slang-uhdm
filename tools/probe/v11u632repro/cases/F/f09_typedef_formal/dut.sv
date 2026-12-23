module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic dout);
  if (NB > 1) begin : gb
    typedef logic [NB-1:0] vec_t;
    function automatic logic red(input vec_t vv);
      return ^vv;
    endfunction
    assign dout = red(din);
  end
endmodule
