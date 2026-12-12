module dut(input logic [5:0] a, output logic [5:0] o);
  localparam int W = 3;
  typedef enum logic [W-1:0] { Q_HIGH = 3'b011, Q_LOW = 3'b100 } q_e;
  q_e x [2];
  for (genvar i = 0; i < 2; i++) begin : g
    assign x[i] = q_e'(a[i*3+:3]) ^ q_e'(~a[i*3+:3]);
    assign o[i*3+:3] = x[i];
  end
endmodule
