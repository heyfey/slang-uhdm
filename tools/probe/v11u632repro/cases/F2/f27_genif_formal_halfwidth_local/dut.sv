module top #(parameter int NB = 4) (input logic [NB-1:0] din, output logic [1:0] dout);
  if (NB > 2) begin : gb
    localparam int HW = NB / 2;
    function automatic logic [HW-1:0] lo(logic [NB-1:0] vv, logic [HW-1:0] mm);
      return vv[HW-1:0] & mm;
    endfunction
    assign dout = lo(din, '1);
  end
endmodule
