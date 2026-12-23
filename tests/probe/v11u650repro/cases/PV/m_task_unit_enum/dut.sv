typedef enum logic [2:0] { NOP = 0, LD, ST, JMP } op_t;
module dut (output logic [7:0] w);
  task automatic t(input logic [7:0] a [ST]);
  endtask
  assign w = 0;
endmodule
