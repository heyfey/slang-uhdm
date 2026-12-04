// a $unit class's out-of-body task definition
class c;
  int x;
  extern task t(int a);
endclass
task c::t(int a); x = a; endtask
module top; c o; endmodule
