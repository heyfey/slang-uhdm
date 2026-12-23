package ps;
  typedef enum logic [3:0] { MuBiOn = 4'b0101, MuBiOff = 4'b1010 } mubi_e;
  typedef logic [3:0] nib_t;
  parameter nib_t NIB = 4'h3;
endpackage
module ch import ps::*; (input mubi_e en_i, input nib_t n_i, input logic clk,
                         output logic a, b, c, d, output logic [31:0] k);
  export "DPI-C" function get_key;
  function automatic int unsigned get_key();
    return 32'hdeadbeef;
  endfunction
  export "DPI-C" function get_static;
  function int get_static();
    return 3;
  endfunction
  export "DPI-C" task do_task;
  task automatic do_task(input int x);
  endtask
  function automatic int plain();
    return 1;
  endfunction
  always_comb begin
    a = (en_i == MuBiOn);
    b = (en_i != MuBiOff);
    c = (n_i == NIB);
  end
  always_ff @(posedge clk) d <= (en_i == MuBiOn) && (n_i != NIB);
  assign k = get_key() + plain();
endmodule
module dut import ps::*; (input mubi_e en_i, input nib_t n_i, input logic clk,
                          output logic [3:0] x, y, output logic [31:0] k0, k1);
  ch u0 (.en_i(en_i), .n_i(n_i), .clk(clk), .a(x[0]), .b(x[1]), .c(x[2]), .d(x[3]), .k(k0));
  ch u1 (.en_i(en_i), .n_i(n_i), .clk(clk), .a(y[0]), .b(y[1]), .c(y[2]), .d(y[3]), .k(k1));
endmodule
