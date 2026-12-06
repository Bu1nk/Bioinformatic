# Задание 5. Сравнение предсказанных структур

Абрамкин Никита Сергеевич, группа 23213

Исходная последовательность из таблицы лежит в [sequence.fasta](sequence.fasta). В ней 100 аминокислот.

Для предсказания структуры выбраны [ESMFold](https://colab.research.google.com/github/sokrypton/ColabFold/blob/main/ESMFold.ipynb) и [RoseTTAFold2](https://colab.research.google.com/github/sokrypton/ColabFold/blob/main/RoseTTAFold2.ipynb). Для сравнения цепей A используется веб-версия [TM-align](https://zhanggroup.org/TM-align/).

## RoseTTAFold2

Для расчёта использовались веса RF2_apr23, 6 итераций и seed 0. MMseqs2 построил множественное выравнивание, после фильтрации в расчёт пошло 2048 последовательностей. Средний pLDDT по Cα в результирующем PDB составил 80,85 из 100.

Исходная ячейка установки не запустилась на Python 3.13 из-за DGL. Расчёт выполнен в Colab на Tesla T4 в отдельной среде с Python 3.11, PyTorch 2.4.0 и DGL 2.4.0. В ноутбуке сохранён вывод расчёта.

- [Ноутбук RoseTTAFold2](notebooks/RoseTTAFold2.ipynb)
- [Предсказанная структура](results/rosettafold2/rf2_seed0_00_pred.pdb)
- [Лог расчёта](results/rosettafold2/task5_rf2.log)

## ESMFold

Ячейка установки исходного ноутбука остановилась при сборке расширения OpenFold. В том же сеансе Colab запустил ESMFold v1 через Transformers 4.57.6 с [весами модели](https://huggingface.co/biohub/esmfold_v1). Использовал 3 итерации. Средний pLDDT по Cα в результирующем PDB составил 87,24 из 100, pTM составил 0,8196.

- [Ноутбук ESMFold](notebooks/ESMFold.ipynb)
- [Предсказанная структура](results/esmfold/esmfold_v1.pdb)
- [Лог расчёта](results/esmfold/task5_esmfold.log)

## TM-align

Проверил, что оба PDB содержат исходную последовательность целиком. Каждый файл содержит одну модель с цепью A. В веб-форму первым отправил ESMFold, вторым RoseTTAFold2. В наложении сервер обозначил их как цепи A и B соответственно.

| Параметр | Значение |
| --- | ---: |
| Выровнено остатков | 100 из 100 |
| RMSD по отчёту TM-align | 1,33 Å |
| TM-score относительно каждой из моделей | 0,92801 |
| Доля одинаковых остатков в выравнивании | 1,000 |

Сохранил [отчёт сервера](results/tmalign/result.html), [текстовый вывод](results/tmalign/alignment.txt) и [все файлы выравнивания](results/tmalign). Для визуализации использовал [полноатомное наложение](results/tmalign/F1795617954802276.pdb) из этой выдачи.

## PyMOL

В PyMOL раскрасил цепь A (ESMFold) синим, а цепь B (RoseTTAFold2) оранжевым. Сохранил [сессию PyMOL](results/visualization/alignment.pse), проверил её повторным открытием. Скрипт [visualize.pml](visualize.pml) запускается из папки `Task5`.

![Наложение ESMFold и RoseTTAFold2](results/visualization/alignment.png)

## Вывод

Предсказания близки. Выровнялась вся цепь, а TM-score 0,928 показывает, что модели сходятся по общей укладке. Наибольшее расхождение на N-конце. В сохранённом наложении Cα первых двух остатков разошлись примерно на 7,2 и 6,5 Å. У обоих предсказаний уверенность на этих остатках ниже средней по цепи. Сравнение показывает согласие между моделями. Для оценки точности нужна экспериментальная структура.
