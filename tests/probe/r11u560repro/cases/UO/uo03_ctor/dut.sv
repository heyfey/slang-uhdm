// control: an out-of-body constructor and task
class c;
  int x;
  extern function new(int a);
  extern task t();
endclass
function c::new(int a); x = a; endfunction
task c::t(); x = 0; endtask
module top; c o; endmodule
