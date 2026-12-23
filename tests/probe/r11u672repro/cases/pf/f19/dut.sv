package aa;
  task automatic t;
    output logic [3:0] a;
    reg [$bits(a)-1:0] a_vec;
    a = '0;
  endtask
endpackage
