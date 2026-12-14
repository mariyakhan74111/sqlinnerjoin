-- 1.NAME OF THE EMPLOYEE AND HIS LOCATION OF ALL THE EMPLOYEES .
select ename,loc from emp  inner join dept on emp.deptno=dept.deptno;
select * from 
-- 2.WAQTD DNAME AND SALARY FOR ALL THE EMPLOYEE WORKING IN Accounting.
select dname,sal from emp inner join dept on emp.deptno=dept.deptno where dname='accounting';

-- 3.WAQTD DNAME AND ANNUAL SALARY FOR ALL EMPLOYEES WHOS SALARY IS MORE THAN 2340
select dname,sal*12 annual_sal from emp inner join dept on emp.deptno=dept.deptno where sal>2340;


-- 4.WAQTD ENAME AND DNAME FOR EMPLOYEES HAVING CAHARACTER 'A' IN THEIR DNAME 
   select ename,dname from emp inner join dept on emp.deptno=dept.deptno where dname like '%a%';
   

-- 5.WAQTD ENAME AND DNAME FOR ALL THE EMPLOYEES WORKING AS SALESMAN
select ename,dname from emp inner join dept on emp.deptno=emp.deptno where job='salesman';
-- 6.WADTD DNAME AND JOB FOR ALL THE EMPLOYEES WHOS JOB AND DNAME STARTS WITH CHARACTER 'S'
select dname,job from emp inner join dept on emp.deptno=dept.deptno where job like 'S%' and dname like 'S%';

-- 7.WAQTD DNAME AND MGR NO FOR EMPLOYEES REPORTING TO 7839  
select dname ,mgr from emp inner join dept on emp.deptno=dept.deptno where empno in (select empno from emp where mgr=7839); 
REPORTING TO 7839
-- 8.WAQTD DNAME AND HIREDATE FOR EMPLOYEES HIRED AFTER 83 INTO ACCOUNTING OR RESEARCH DEPT 
select dname,hiredate from emp inner join dept on emp.deptno=dept.deptno  where hiredate >'1981-12-31' and dname in ('accounting','research');
AFTER 83 INTO ACCOUNTING OR RESEARCH DEPT 
-- 9.WAQTD ENAME AND DNAME OF THE EMPLOYEES WHO ARE GETTING COMM IN DEPT 10 OR 30 
select ename,dname from emp inner join dept on emp.deptno=dept.deptno where comm is not null and emp.deptno in (10,30);
-- 10.WAQTD DNAME AND EMPNO FOR ALL THE EMPLOYEES WHO'S EMPNO ARE  (7839,7902) AND ARE WORKING IN LOC 
-- NEW YORK.
select dname,empno from emp inner join dept on emp.deptno=dept.deptno where empno in(7839,7902) and loc='newyork';