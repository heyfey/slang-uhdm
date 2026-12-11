package aa;
  task automatic t;
    input logic [3:0] a;
    reg [$bits(a)-1:0] a_vec;
  endtask
endpackage
