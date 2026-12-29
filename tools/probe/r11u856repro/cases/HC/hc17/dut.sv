interface ifc;
  task t(input integer a);
    $display("t %0d", a);
  endtask
endinterface

module top;
  ifc i();
  initial i.t(1);
endmodule
