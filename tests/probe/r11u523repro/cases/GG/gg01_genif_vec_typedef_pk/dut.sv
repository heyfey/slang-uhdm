module top #(parameter int W = 2) (input logic s, output logic [15:0] o);
  typedef logic [7:0] b_t;
  if (W > 1) begin : g
    b_t [W-1:0] be;
    always_comb begin
      be[0] = s ? '1 : '0;
      be[1] = '0;
    end
    assign o = be;
  end
endmodule
