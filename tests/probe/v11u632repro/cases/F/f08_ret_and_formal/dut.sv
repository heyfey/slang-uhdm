module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic [NB-1:0] dout);
  if (NB > 1) begin : gb
    function automatic logic [NB-1:0] inv(input logic [NB-1:0] vv);
      return ~vv;
    endfunction
    assign dout = inv(din);
  end
endmodule
