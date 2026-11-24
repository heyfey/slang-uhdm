typedef logic [3:0] nib_t;
module top(input logic [3:0] d, output logic [15:0] o);
  for (genvar i = 0; i < 2; i++) begin : a
    for (genvar j = 0; j < 2; j++) begin : b
      nib_t [1:0] w;
      assign w = {d ^ i, d ^ j};
      assign o[(i*2+j)*4 +: 4] = w[1] & w[0];
    end
  end
endmodule
