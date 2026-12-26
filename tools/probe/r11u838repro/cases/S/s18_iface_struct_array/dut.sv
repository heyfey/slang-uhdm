interface bus;
  struct {
    logic x;
    logic z;
  } k [1:0];
endinterface

module top;
  bus b();
endmodule
