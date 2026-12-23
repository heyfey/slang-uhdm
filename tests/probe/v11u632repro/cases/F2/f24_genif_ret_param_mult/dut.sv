module top #(parameter int NB = 2, parameter int NM = 2) (input logic [3:0] din, output logic [3:0] dout);
  if (NB > 1) begin : gb
    function automatic logic [NB*NM-1:0] inv(input logic [3:0] vv);
      return ~vv;
    endfunction
    assign dout = inv(din);
  end
endmodule
