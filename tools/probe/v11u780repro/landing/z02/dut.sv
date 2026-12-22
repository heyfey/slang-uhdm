module top #(
    parameter int A = 5,
    parameter int B = 3,
    parameter logic [7:0] C = 8'h0f
) (
    input  logic [7:0] x,
    output logic [7:0] y
);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int X0 = A ^ B;
    localparam int X1 = (A ^ i) + B;
    localparam int X2 = A ^ B ^ i;
    localparam int X3 = A & (B ^ 1);
    localparam logic [7:0] X4 = C ^ 8'h33;
    localparam int X5 = A ~^ B;
    localparam int X6 = (A > B) ? (A ^ B) : B;
    wire [7:0] t = x ^ X0[7:0] ^ X4;
  end
  if ((A ^ B) == 6) begin : h
    localparam int Y0 = -(A ^ B);
    localparam int Y1 = {A[3:0] ^ B[3:0]};
    assign y = g[0].t ^ g[1].t ^ Y0[7:0];
  end else begin : h
    assign y = '0;
  end
endmodule
