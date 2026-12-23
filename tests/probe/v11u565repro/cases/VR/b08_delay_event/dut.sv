// a $unit:: parameter as a delay and a $unit:: variable in an event control
parameter int D = 5;
logic ev;
module dut(output int z);
  initial begin
    #($unit::D) z = 1;
    @($unit::ev) z = 2;
  end
endmodule
