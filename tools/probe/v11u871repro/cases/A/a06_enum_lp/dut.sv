module top;
  typedef enum logic [2:0] {E0, E1 = 3'd5} e_t;
  parameter Z = 1;
  localparam L = 4'hA;
  localparam LU = 12;
  parameter B01 = E1;
  parameter B11 = Z ? E1 : 3;
  parameter C01 = L;
  parameter C11 = Z ? L : 3;
  parameter D01 = LU;
  parameter D11 = Z ? LU : 3;
  parameter D12 = Z ? (Z ? LU : 2) : 3;
endmodule
