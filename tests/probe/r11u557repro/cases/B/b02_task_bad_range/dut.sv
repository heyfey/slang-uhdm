// § subBodyListUnwrap557: a task whose local's range reads an unset parameter
virtual class C #(parameter int N);
  static task t();
    logic [N-1:0] x;
    int k;
    x = '0;
    k = 2;
  endtask
endclass
