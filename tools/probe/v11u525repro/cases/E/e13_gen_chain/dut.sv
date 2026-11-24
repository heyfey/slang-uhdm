module dut #(parameter bit E = 1) (input logic [7:0] a, output logic [7:0] y);
  typedef logic [3:0] a_t;
  typedef a_t [1:0] b_t;
  if (E) begin : gb
    typedef b_t c_t;
    c_t x;
    assign x = a;
    assign y = x;
  end
endmodule
