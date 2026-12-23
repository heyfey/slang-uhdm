module top(output logic [7:0] o);
  always_comb begin
    logic [1:0][3:0] v;
    v = '{default: 4'hE};
    o = v;
  end
endmodule
