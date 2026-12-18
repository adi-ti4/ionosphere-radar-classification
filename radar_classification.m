% gives X (data) and Y (labels)

load ionosphere              
Y = categorical(Y);          

% split: 70% train, 30% test
rng(1)
c = cvpartition(Y, 'HoldOut', 0.3);
Xtrain = X(training(c), :);
Ytrain = Y(training(c));
Xtest  = X(test(c), :);
Ytest  = Y(test(c));

% train three models
tree = fitctree(Xtrain, Ytrain);
knn  = fitcknn(Xtrain, Ytrain);
svm  = fitcsvm(Xtrain, Ytrain);

% find accuracy of each model
acc1 = mean(predict(tree, Xtest) == Ytest) * 100;
acc2 = mean(predict(knn,  Xtest) == Ytest) * 100;
acc3 = mean(predict(svm,  Xtest) == Ytest) * 100;

disp(['Tree: ', num2str(acc1)])
disp(['KNN: ',  num2str(acc2)])
disp(['SVM: ',  num2str(acc3)])

% graph of accuracy
bar([acc1 acc2 acc3])
set(gca, 'XTickLabel', {'Tree', 'KNN', 'SVM'})
ylabel('Accuracy (%)')
title('Model Comparison')
